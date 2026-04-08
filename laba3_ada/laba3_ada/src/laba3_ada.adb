with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
-- Додаємо стандартні бібліотеки для роботи з рядками
with Ada.Strings; use Ada.Strings;
with Ada.Strings.Fixed; use Ada.Strings.Fixed;

procedure Laba3_ada is
   Storage_Size, Total_Items, Producers_Count, Consumers_Count : Integer;
begin

   Put("Input storage size "); Get(Storage_Size);
   Put("Input the number of the items  "); Get(Total_Items);
   Put("Input producer count "); Get(Producers_Count);
   Put("Input consumer count "); Get(Consumers_Count);

   declare
      type String_Array is array (Positive range <>) of Unbounded_String;
      
      protected type Storage_Manager (Max_Size : Integer) is
         entry Add_Item (Item : in Unbounded_String; Producer_Id : in Integer);
         entry Take_Item (Consumer_Id : in Integer);
      private
         Storage : String_Array(1 .. Max_Size);
         Count   : Integer := 0;
         In_Idx  : Integer := 1;
         Out_Idx : Integer := 1;
      end Storage_Manager;

      protected body Storage_Manager is
         entry Add_Item (Item : in Unbounded_String; Producer_Id : in Integer) when Count < Max_Size is
         begin
            Storage(In_Idx) := Item;
            In_Idx := (In_Idx mod Max_Size) + 1;
            Count := Count + 1;
            Put_Line("[Producer " & Trim(Integer'Image(Producer_Id), Left) & "] added " & To_String(Item) & ". Storage: " & Trim(Integer'Image(Count), Left));
         end Add_Item;

         entry Take_Item (Consumer_Id : in Integer) when Count > 0 is
            Item : Unbounded_String;
         begin
            Item := Storage(Out_Idx);
            Out_Idx := (Out_Idx mod Max_Size) + 1;
            Count := Count - 1;
            Put_Line("[Consumer " & Trim(Integer'Image(Consumer_Id), Left) & "] took " & To_String(Item) & ". Storage: " & Trim(Integer'Image(Count), Left));
         end Take_Item;
      end Storage_Manager;

      Manager : Storage_Manager(Storage_Size);


      task type Producer is
         entry Start(Id : Integer; Items_Count : Integer);
      end Producer;

      task body Producer is
         My_Id : Integer;
         My_Items_Count : Integer;
         Item_Name : Unbounded_String;
      begin
         accept Start(Id : Integer; Items_Count : Integer) do
            My_Id := Id;
            My_Items_Count := Items_Count;
         end Start;

         for I in 0 .. My_Items_Count - 1 loop
            Item_Name := To_Unbounded_String("Item_" & Trim(Integer'Image(My_Id), Left) & "_" & Trim(Integer'Image(I), Left));
            Manager.Add_Item(Item_Name, My_Id);
         end loop;
      end Producer;


      task type Consumer is
         entry Start(Id : Integer; Items_Count : Integer);
      end Consumer;

      task body Consumer is
         My_Id : Integer;
         My_Items_Count : Integer;
      begin
         accept Start(Id : Integer; Items_Count : Integer) do
            My_Id := Id;
            My_Items_Count := Items_Count;
         end Start;

         for I in 1 .. My_Items_Count loop
            Manager.Take_Item(My_Id);
            delay 0.1; 
         end loop;
      end Consumer;

      
      type Producer_Array is array(1 .. Producers_Count) of Producer;
      type Consumer_Array is array(1 .. Consumers_Count) of Consumer;

      Producers : Producer_Array;
      Consumers : Consumer_Array;

      Base_Prod, Rem_Prod, Items_To_Produce : Integer;
      Base_Cons, Rem_Cons, Items_To_Consume : Integer;

   begin
      Base_Prod := Total_Items / Producers_Count;
      Rem_Prod := Total_Items mod Producers_Count;
      for I in 1 .. Producers_Count loop
         Items_To_Produce := Base_Prod;
         if I <= Rem_Prod then
            Items_To_Produce := Items_To_Produce + 1;
         end if;
         Producers(I).Start(I, Items_To_Produce);
      end loop;

      Base_Cons := Total_Items / Consumers_Count;
      Rem_Cons := Total_Items mod Consumers_Count;
      for I in 1 .. Consumers_Count loop
         Items_To_Consume := Base_Cons;
         if I <= Rem_Cons then
            Items_To_Consume := Items_To_Consume + 1;
         end if;
         Consumers(I).Start(I, Items_To_Consume);
      end loop;
   end;

   Put_Line("The End");
end Laba3_ada;