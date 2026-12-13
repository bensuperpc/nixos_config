#include <BS_thread_pool.hpp>
#include <boost/version.hpp>
#include <fff.h>
#include <gtest/gtest.h>
#include <openssl/opensslv.h>

DEFINE_FFF_GLOBALS;
FAKE_VALUE_FUNC(int, read_sensor);

TEST(GccDevshell, Arithmetic)
{
    EXPECT_EQ(2 + 2, 4);
}

TEST(GccDevshell, BoostAndOpensslHeadersAvailable)
{
    EXPECT_GT(BOOST_VERSION, 0);
    EXPECT_GT(OPENSSL_VERSION_NUMBER, 0);
}

TEST(GccDevshell, ThreadPool)
{
    BS::thread_pool pool(2);
    EXPECT_EQ(pool.submit_task([] { return 6 * 7; }).get(), 42);
}

TEST(GccDevshell, FakeFunction)
{
    read_sensor_fake.return_val = 42;
    EXPECT_EQ(read_sensor(), 42);
    EXPECT_EQ(read_sensor_fake.call_count, 1u);
}
