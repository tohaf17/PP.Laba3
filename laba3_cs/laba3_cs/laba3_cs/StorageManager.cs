using System;
using System.Collections.Generic;
using System.Text;

namespace laba3_cs
{
    public class StorageManager
    {
        private readonly Semaphore Access;
        private readonly Semaphore Full;
        private readonly Semaphore Empty;
        private readonly List<string> Storage;

        public StorageManager(int storageSize)
        {
            Access = new Semaphore(1, 1);
            Full = new Semaphore(storageSize, storageSize);
            Empty = new Semaphore(0, storageSize);
            Storage = new List<string>();
        }

        public void AddItem(string item, int producerId)
        {
            Full.WaitOne();
            Access.WaitOne();

            Storage.Add(item);
            Console.WriteLine($"[Виробник {producerId}] додав {item}. Сховище: {Storage.Count}");

            Access.Release();
            Empty.Release();
        }

        public void TakeItem(int consumerId)
        {
            Empty.WaitOne();
            Access.WaitOne();

            string item = Storage[0];
            Storage.RemoveAt(0);
            Console.WriteLine($"[Споживач {consumerId}] взяв {item}. Сховище: {Storage.Count}");

            Access.Release();
            Full.Release();
        }
    }
}
