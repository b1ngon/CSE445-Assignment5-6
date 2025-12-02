using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.Text;

namespace WebApplication
{
    public class Service1 : IService1
    {
        public int c2f(int c)
        {
            double f = (Convert.ToDouble(c) * (9.0 / 5.0) + 32.0);
            int rounded = (int)Math.Round(f);
            return rounded;
        }

        public int f2c(int f)
        {
            double c = (Convert.ToDouble(f) - 32.0) * (5.0 / 9.0);
            int rounded = (int)Math.Round(c);
            return rounded;
        }
    }
}