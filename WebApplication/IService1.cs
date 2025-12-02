using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.Text;

namespace WebApplication
{
    [ServiceContract]
    public interface IService1
    {
        [OperationContract]
        int c2f(int c);

        [OperationContract]
        int f2c(int f);
    }
}