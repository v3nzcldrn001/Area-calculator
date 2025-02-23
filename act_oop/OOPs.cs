using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace act_oop
{
    internal class OOPs
    {
        public double calculate(double lenght, double width) 
        {
            return lenght * width; 
        }
        public double calculate(double radius )
        {
            return Math.PI * (radius * radius);
        }
        public double calculate(double baselenght, double height, bool triangle)
        {
            if (triangle)
            {
                return 0.5 * baselenght * height;
            }
            else
            {
                return baselenght * height;

            }
        }



    }
}
