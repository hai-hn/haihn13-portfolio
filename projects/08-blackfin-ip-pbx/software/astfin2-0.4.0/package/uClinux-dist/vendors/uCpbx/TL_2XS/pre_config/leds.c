/* Sample module for LED testing on Telesto Board mark@astfin.org */

#include <linux/init.h>
#include <asm/gpio.h>
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/device.h>
#include <linux/platform_device.h>
 
MODULE_DESCRIPTION("led tester");
MODULE_AUTHOR("mark@astfin.org");
MODULE_LICENSE("GPL");

static int led_tester_module_drv_probe(struct device *dev)
{
    return 0;
}
 
static int led_tester_module_drv_remove(struct device *dev)
{
    return 0;
}
 
static struct device_driver led_tester_module_driver = {
    .name           = "led_tester_module",
    .bus            = &platform_bus_type,
    .probe          = led_tester_module_drv_probe,
    .remove         = led_tester_module_drv_remove,
};
 
static int __init led_tester_module_init(void)
{
    int ret;
    ret = gpio_request(GPIO_2, "led tester");
    if (ret) {
        printk(KERN_WARNING "led tester: unable to request GPIO_2\n");
        return ret;
    }
    ret = gpio_request(GPIO_3, "led tester");
    if (ret) {
        printk(KERN_WARNING "led tester: unable to request GPIO_3\n");
        return ret;
    }
    gpio_direction_output(GPIO_2);
    gpio_set_value(GPIO_2, 0);
    printk(KERN_DEBUG "led tester: Turned PF2 LED on...\n");
    gpio_direction_output(GPIO_3);
    gpio_set_value(GPIO_3, 0);
    printk(KERN_DEBUG "led tester: Turned PF3 LED on...\n");
    printk(KERN_DEBUG "led tester: Cheers...\n");
    
    return driver_register(&led_tester_module_driver);
}
 
static void __exit led_tester_module_cleanup(void)
{
    gpio_set_value(GPIO_2, 1); 
    printk(KERN_DEBUG "led tester: Turned PF2 LED off...\n");
    gpio_set_value(GPIO_3, 1);
    printk(KERN_DEBUG "led tester: Turned PF3 LED off...\n");
    gpio_free(GPIO_2);
    gpio_free(GPIO_3);
    printk(KERN_DEBUG "led tester: Exiting...\n");
    driver_unregister(&led_tester_module_driver);
}
 
module_init(led_tester_module_init);
module_exit(led_tester_module_cleanup);
