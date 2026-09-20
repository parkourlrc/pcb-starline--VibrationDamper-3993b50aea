#include "imu_icm42688.h"
#include "platform.h"

/* ICM-42688-P register map (subset) */
#define REG_WHO_AM_I        0x75
#define WHO_AM_I_VALUE      0x47
#define REG_PWR_MGMT0       0x4E
#define REG_GYRO_CONFIG0    0x4F
#define REG_ACCEL_CONFIG0   0x50
#define REG_INT_CONFIG      0x14
#define REG_INT_SOURCE0     0x65
#define REG_ACCEL_DATA_X1   0x1F

static bool write_reg(uint8_t reg, uint8_t val)
{
    uint8_t tx[2] = { (uint8_t)(reg & 0x7F), val };
    uint8_t rx[2] = {0};
    Platform_SpiCs(true);
    bool ok = Platform_SpiTransfer(tx, rx, 2);
    Platform_SpiCs(false);
    return ok;
}

static bool read_regs(uint8_t reg, uint8_t *buf, uint16_t n)
{
    uint8_t tx0 = (uint8_t)(reg | 0x80);
    uint8_t rx0 = 0;
    Platform_SpiCs(true);
    if (!Platform_SpiTransfer(&tx0, &rx0, 1)) {
        Platform_SpiCs(false);
        return false;
    }
    for (uint16_t i = 0; i < n; i++) {
        uint8_t t = 0xFF, r = 0;
        if (!Platform_SpiTransfer(&t, &r, 1)) {
            Platform_SpiCs(false);
            return false;
        }
        buf[i] = r;
    }
    Platform_SpiCs(false);
    return true;
}

bool Imu_WhoAmI(uint8_t *id)
{
    uint8_t v = 0;
    if (!read_regs(REG_WHO_AM_I, &v, 1)) return false;
    if (id) *id = v;
    return v == WHO_AM_I_VALUE;
}

bool Imu_Init(void)
{
    Platform_SpiCs(false);
    Platform_DelayMs(10);
    uint8_t id = 0;
    if (!Imu_WhoAmI(&id)) return false;

    /* Accel+gyro LN mode */
    if (!write_reg(REG_PWR_MGMT0, 0x0F)) return false;
    Platform_DelayMs(1);
    /* Gyro ±2000 dps, ODR 2 kHz -> 0x05 per DS table (verify) */
    if (!write_reg(REG_GYRO_CONFIG0, 0x05)) return false;
    /* Accel ±4g, ODR 2 kHz */
    if (!write_reg(REG_ACCEL_CONFIG0, 0x45)) return false;
    /* UI data ready on INT1 */
    if (!write_reg(REG_INT_CONFIG, 0x02)) return false;
    if (!write_reg(REG_INT_SOURCE0, 0x08)) return false;
    return true;
}

bool Imu_Start(void)
{
    Platform_ImuExtiEnable(true);
    return true;
}

bool Imu_ReadAccelGyro(float *ax, float *ay, float *az, float *gx, float *gy, float *gz)
{
    uint8_t raw[12];
    if (!read_regs(REG_ACCEL_DATA_X1, raw, 12)) return false;
    int16_t iax = (int16_t)((raw[0] << 8) | raw[1]);
    int16_t iay = (int16_t)((raw[2] << 8) | raw[3]);
    int16_t iaz = (int16_t)((raw[4] << 8) | raw[5]);
    int16_t igx = (int16_t)((raw[6] << 8) | raw[7]);
    int16_t igy = (int16_t)((raw[8] << 8) | raw[9]);
    int16_t igz = (int16_t)((raw[10] << 8) | raw[11]);
    const float as = 4.0f / 32768.0f;      /* ±4g */
    const float gs = 2000.0f / 32768.0f;  /* ±2000 dps */
    if (ax) *ax = iax * as;
    if (ay) *ay = iay * as;
    if (az) *az = iaz * as;
    if (gx) *gx = igx * gs;
    if (gy) *gy = igy * gs;
    if (gz) *gz = igz * gs;
    return true;
}
