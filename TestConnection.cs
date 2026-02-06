using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using TaskManagementSystem.Models;

namespace TaskManagementSystem
{
    public class TestConnection
    {
        public static void TestDatabaseConnection()
        {
            try
            {
                using (var context = new TaskManagementContext())
                {
                    var usersCount = context.Users.Count();
                    var tasksCount = context.Tasks.Count();

                    Console.WriteLine($"Users: {usersCount}, Tasks: {tasksCount}");
                    Console.WriteLine("Database connection successful!");
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
            }
        }
    }
}