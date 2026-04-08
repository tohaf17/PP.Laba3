using System;
using System.Collections.Generic;
using System.Text;

namespace laba3_cs
{
    public class Producer
    {
        private readonly int id;
        private readonly int itemsCount;
        private readonly StorageManager manager;

        public Producer(int id, int itemsCount, StorageManager manager)
        {
            this.id = id;
            this.itemsCount = itemsCount;
            this.manager = manager;
        }

        public void Run()
        {
            for (int i = 0; i < itemsCount; i++)
            {
                string item = $"Item_{id}_{i}";
                manager.AddItem(item, id);
            }
        }
    }
}
