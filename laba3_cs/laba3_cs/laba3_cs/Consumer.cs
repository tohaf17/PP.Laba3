using System;
using System.Collections.Generic;
using System.Text;

namespace laba3_cs
{
    public class Consumer
    {
        private readonly int id;
        private readonly int itemsCount;
        private readonly StorageManager manager;

        public Consumer(int id, int itemsCount, StorageManager manager)
        {
            this.id = id;
            this.itemsCount = itemsCount;
            this.manager = manager;
        }

        public void Run()
        {
            for (int i = 0; i < itemsCount; i++)
            {
                manager.TakeItem(id);
                Thread.Sleep(1000); 
            }
        }
    }
}
