using System;
using System.Collections.Generic;
using System.Threading;

namespace laba3_cs
{
    class Program
    {
        static void Main(string[] args)
        {
            Console.OutputEncoding = System.Text.Encoding.UTF8;
            Console.Write("Введіть розмір сховища: ");
            int storageSize = int.Parse(Console.ReadLine());

            Console.Write("Введіть загальну кількість продукції: ");
            int totalItems = int.Parse(Console.ReadLine());

            Console.Write("Введіть кількість Виробників: ");
            int producersCount = int.Parse(Console.ReadLine());

            Console.Write("Введіть кількість Споживачів: ");
            int consumersCount = int.Parse(Console.ReadLine());

            StorageManager manager = new StorageManager(storageSize);
            List<Thread> threads = new List<Thread>();

            int baseProducerItems = totalItems / producersCount;
            int remainderProducerItems = totalItems % producersCount;

            for (int i = 0; i < producersCount; i++)
            {
                int itemsToProduce = baseProducerItems + (i < remainderProducerItems ? 1 : 0);
                int producerId = i + 1;

                Producer producer = new Producer(producerId, itemsToProduce, manager);
                Thread pThread = new Thread(producer.Run);
                threads.Add(pThread);
                pThread.Start();
            }

            int baseConsumerItems = totalItems / consumersCount;
            int remainderConsumerItems = totalItems % consumersCount;

            for (int i = 0; i < consumersCount; i++)
            {
                int itemsToConsume = baseConsumerItems + (i < remainderConsumerItems ? 1 : 0);
                int consumerId = i + 1;

                Consumer consumer = new Consumer(consumerId, itemsToConsume, manager);
                Thread cThread = new Thread(consumer.Run);
                threads.Add(cThread);
                cThread.Start();
            }

            foreach (var thread in threads)
            {
                thread.Join();
            }

            Console.WriteLine("Усі потоки завершили роботу. Програма коректно закривається.");
            Console.ReadKey();
        }
    }
}