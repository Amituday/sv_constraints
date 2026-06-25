class trans;
   bit [2:0] q1[$];
   rand bit [2:0]add;
       constraint i1{if (q1.size!=0)
             foreach(q1[i]) add!= q1[i];}
    
    function void post_randomize();
        q1.push_back(add);
      if($size(q1)==8)
        q1.delete();
        endfunction

endclass

module test;
int suc;
 initial begin 
      trans t1;
      t1=new;
   repeat(10) begin
    suc=t1.randomize();
    $display("%0d",t1.add);
   end
 end 
endmodule

 
  class transation ; 
    rand bit [15:0]pkt_len;
       constraint oversize{pkt_len inside{[150:200]};}
  endclass
  
  class trans extends transation;
    constraint smallersize{pkt_len inside{250};}
  endclass 
module test;
   trans t1=new; 
     initial begin 
        assert(t1.randomize());
       $display("pktlength for green is %d",t1.pkt_len); 
     end 
endmodule
        
class trans; 
   int a[];
   rand int unsigned index;
  constraint c1 {index < a.size();}

   function int ran_in;
      return a[index];
    endfunction  
endclass

trans t1;
  
  module test; 
    int suc;
    initial begin 
       t1=new;
       
        t1.a={1,2,3,4,5,6,7,8,9};
        suc=t1.randomize();
        $display("the the random index is %0d",t1.index);
        $display("the array element in that index is %0d",t1.ran_in);
    end 
  endmodule 

  class trans; 
   rand int a[];
   rand int unsigned index;
  
  constraint c0 {a.size() == 5;}
  constraint c1 {index < a.size();}
  constraint c2 {foreach (a[i])
                     a[i] inside {[200:350]};}
endclass

trans t1;
  
  module test; 
    int suc;
    initial begin 
       t1=new;
       
       repeat(10)begin 
        suc=t1.randomize();
       end 
        $display("the the random index is %0d",t1.index);
        $display("the array element in that index is %0d",t1.a[t1.index]);
    end 
  endmodule 


class trans; 
  rand bit[2:0]a[12];

   constraint c1{foreach (a[i])
     a[i]==((i+3)/3);}
   endclass

   trans t1; 
    module test ; 
     int suc; 
       initial begin 
         t1=new;
          suc=t1.randomize();
         foreach(t1.a[i])
           $display("%0d",t1.a[i]);
       end 
    endmodule

class trans; 
  rand bit a[10];

   constraint c1{foreach (a[i])
     if(i%2==0)
      d[i]==0;
      else 
      d[i]==1;}
   endclass

   trans t1; 
    module test ; 
     int suc; 
       initial begin 
         t1=new;
          suc=t1.randomize();
         foreach(t1.a[i])
           $display("%0d",t1.a[i]);
       end 
    endmodule

class trans ; 
  rand bit [3:0] a [10];
  constraint c1{foreach(a[i]) 
       if (i<5) 
         if(i==0)
         a[0]==9;
         else 
        a[i]==a[i-1]-2;
       
      else  
       if(i==5)
       a[5]==0;
       else
         a[i]==a[i-1]+2;
       
  
  }
  endclass

  trans t1; 

  module test; 
    int suc; 
     initial begin 
       t1=new; 
       suc= t1.randomize();
       foreach(t1.a[i])
           $display("%0d",t1.a[i]);
       end 
    endmodule

// series 1,22,333,4444,55555,666666,......

class trans; 
  rand int a[6];
   
   constraint c1{foreach(a[i])
                  if(i==0)
                    a[i]==1;
                   else if(i==1) 
                   a[i]==(power(i) +(a[i-1])) *(i+1);
                   else
                     a[i]==(power(i) +(a[i-1]/i)) *(i+1);
 
                   }

   function int power(int h);
      int p=1;
      while(h!=0)begin 	
        p=p*10;
        h--;
     end 
     return p ;
  endfunction 
endclass
 
 trans t1; 
     module test; 
     int suc; 
        initial begin 
            t1=new;
            suc = t1.randomize();
             foreach(t1.a[i])begin 
              $write("%0d ",t1.a[i]);
            end 
       end 
   endmodule 

// sum of the even and odd numbers from the both randomy genetrated arrays
 
 class trans;
  rand int a[];
  rand int b[];

  
  constraint c1 {
    a.size() == 5;
    b.size() == 5;
  }

 
  constraint c2 {
    foreach (a[i]) a[i] inside {[1:20]};
    foreach (b[i]) b[i] inside {[1:20]};
  }

  
  function void post_randomize();
    int even, odd;
    int a_even, b_even;
    int a_odd,  b_odd;

    $display("Array a = %p", a);
    $display("Array b = %p", b);

    a_even = a.sum with ((item % 2 == 0) ? item : 0);
    b_even = b.sum with ((item % 2 == 0) ? item : 0);
    even   = a_even + b_even;

    a_odd  = a.sum with ((item % 2 == 1) ? item : 0);
    b_odd  = b.sum with ((item % 2 == 1) ? item : 0);
    odd    = a_odd + b_odd;                                                                                                                            

    $display("Sum of EVEN numbers = %0d", even);
    $display("Sum of ODD numbers  = %0d", odd);
  endfunction
endclass

module test;
  trans t1;
  int suc;

  initial begin
    t1 = new();

    repeat (5) begin
      suc = t1.randomize();
      if (!suc)
        $fatal("Randomization failed");
      $display("-------------------------");
    end
  end
endmodule


 			

class trans; 
  rand int a[4][4];
   
   constraint c1{foreach(a[i])
                   foreach(a[j])
                   if(i>j) a[i][j]==j++;
                   else if(i<=j)a[i][j]==i+1;
                   }
          endclass
 
 trans t1; 
    module test;  
     int suc; 
        initial begin 
            t1=new;
            suc = t1.randomize();
             foreach(t1.a[i])begin 
                foreach(t1.a[j])begin 
            $write("%0d ",t1.a[i][j]);
            end 
            $display();
       end 
          end 
   endmodule 





class trans; 
  rand int a[4][4];
   
   constraint c1{foreach(a[i])
                   foreach(a[j])
                     if(i>j) a[i][j]==j+1;
                 else if(i<=j) a[i][j]==i+1;
                   }
          endclass
 
 trans t1; 
    module test;  
     int suc; 
        initial begin 
            t1=new;
            suc = t1.randomize();
             foreach(t1.a[i])begin 
                foreach(t1.a[j])begin 
            $write("%0d ",t1.a[i][j]);
            end 
            $display();
       end 
          end 
   endmodule 



class trans;
  rand int arr[3][3];

constraint ab_c {
    foreach (arr[i,j]) {
      arr[i][j] inside {[1:20]};
      arr[i].sum() with (int'(item)) == 15; // rows
      arr.sum() with (int'(arr[item.index][i])) == 15; //cols
      arr.sum() with (int'(arr[item.index][item.index])) == 15; // diag1
      arr.sum() with (int'(arr[item.index][2-item.index])) == 15;// diag2
      
    
    }
  } 
endclass
    
trans t1;
module test; 
   int suc;
   .
    initial begin 
       t1=new;
            suc = t1.randomize();
      foreach(t1.arr[i])begin 
        foreach(t1.arr[j])begin 
          $write("%0d ",t1.arr[i][j]);
            end 
            $display();
       end 
          end 
endmodule

  
class trans ; 
   rand int a[3][3];

   constraint c1{ foreach(a[i,j])
                    
              a[i].sum() with (a[item].sum())<1000;}
  constraint c2 { a inside {[1:999]};}
   endclass 

 trans t1;
   module test;
      int suc; 
        initial begin 
           suc = t1.randomize();
           foreach(t1.a[i])begin 
        foreach(t1.a[j])begin 
          $write("%0d ",t1.a[i][j]);
            end 
            $display();
       end 
          end 
endmodule


class trans ; 
   rand int a[3][3];

   constraint c1{ foreach(a[i,j])
                    a[i][j] inside {[1:999]};
              a.sum() with (int'(a[i][j]))<1000;}
   endclass 

 trans t1;
   module test;
      int suc; 
        initial begin 
           suc = t1.randomize();
           foreach(t1.arr[i])begin 
        foreach(t1.arr[j])begin 
          $write("%0d ",t1.arr[i][j]);
            end 
            $display();
       end 
          end 
endmodule

class trans ; 
  rand bit [3:0] a[5] ;
  int b[5]; 
  
  constraint c{foreach (a[i])
                   if (i==0)
                    a[0]==0; 
                    else 
                     a[i]==a[i-1]+2;}
  constraint c1{foreach(b[i])
                    b[i]==fact()}         
endclass
trans t1; 
     module test; 
     int suc; 
        initial begin 
            t1=new;
            suc = t1.randomize();
             foreach(t1.a[i])begin 
              $write("%0d ",t1.a[i]);
            end 
       end 
   endmodule 

/// constraints for the first even 5 even numbers factorial 
   class trans ; 
      rand int a[5];
      
      constraint c1{foreach(a[i])
        a[i]==fact(2*i);}
  endclass


  function int fact(int n );
  int res;
       if(n==0)
        begin 
           res=1;
        end 
        else begin 
          res=1;
     for (int i =1 ;i<=n ;i++ ) begin
         res=res*i;
     end
      end 
      return res; 
  endfunction 

  trans t1;  
   module test; 
     int suc; 
      initial begin 
          t1=new;
         suc = t1.randomize();
          for (int i =0;i<5 ;i++ ) begin
            $display("%0d ! = %0d",i*2,t1.a[i]);  
          end
      end 
    endmodule 

// constrains for the first five odd numbers factorials 

  class trans ; 
      rand int a[5];
      
      constraint c1{foreach(a[i])
        a[i]==fact(2*i+1);}
  endclass


  function int fact(int n );
  int res;
       if(n==0)
        begin 
           res=1;
        end 
        else begin 
          res=1;
     for (int i =1 ;i<=n ;i++ ) begin
         res=res*i;
     end
      end 
      return res; 
  endfunction 

  trans t1; 
   module test; 
     int suc; 
      initial begin 
          t1=new;
         suc = t1.randomize();
          for (int i =0;i<5 ;i++ ) begin
            $display("%0d ! = %0d",i*2+1,t1.a[i]);  
          end
      end 
    endmodule 

// random number generation for the real numbers 
   class trans ; 
      rand int a;
      real b; 
      constraint c1{a inside{[1356 : 2683]};}

      function void post_randomize();
      b=a/1000.0;
     endfunction
  endclass

   

   trans t1;
     module test; 
      int suc; 
        initial begin 
          t1=new;
          
          repeat(5)begin
            suc=t1.randomize();
          $display("the randmon generated number is %0.3f",t1.b);
          end 
        end 
        endmodule


// 0,2,1,3,4,6,5,7,8

class trans; 
  rand int a[9];
   
   constraint c1{foreach(a[i])
                  a[i]==i;
                  }
  function void post_randomize();
     int temp;
    foreach (a[i])begin 
      if(i==1||i==5)
        begin 
          temp=a[i];
          a[i]=a[i+1];
          a[i+1]=temp;
        end 
    end 
  endfunction 
endclass
 
 trans t1; 
     module test; 
     int suc; 
        initial begin 
            t1=new;
            suc = t1.randomize();
             foreach(t1.a[i])begin 
              $write("%0d ",t1.a[i]);
            end 
       end 
   endmodule 


   class trans;
     rand bit [31:0]a;
       constraint c1{($countones(a)==11);}
       constraint c2{foreach(a[i])
                      if(i%2==1)
                         a[i]==0;
                      }
      endclass

      trans t1; 
        module test; 
         int suc; 
         initial begin 
           t1= new; 
            suc=t1.randomize();
            foreach(a[i])begin 
              $display("%b",t1.a[i]);
              
            end
         end 
         endmodule


 class trans ; 
    rand bit [31:0]v;
    rand int i1,i2;

    constraint c1{i1 inside{[0:22]};}
    constraint c2{i2 inside {[0:31]};}
    constraint c3{i2==i1+9;}
    constraint c4{foreach(v[i])
      if(i inside {[i1:i2]})
                        v[i]==0;
                     else 
                        v[i]==1;}

  endclass 


  trans t1; 
   
   module test ; 
    int suc; 
      initial begin 
        t1=new;
        // suc=t1.randomize(); 
        foreach(t1.v[i])begin 
           suc=t1.randomize();
          $display("%b",t1.v);
        end 
      end 
      endmodule 


// sum of the all the lements in the array shoud be less than 1000;with random values range between 1:1000;


     class trans ; 
        rand int a[3][3];
       
         
         constraint c2{foreach(a[i,j]) a[i][j] inside {[1:999]};
                       a.sum() with (a[item.index].sum()) < 1000; }
            
     endclass
     
 trans t1;
   module test;
      int suc; 
        initial begin 
          t1=new;
          repeat(10)begin 
           suc = t1.randomize();
           foreach(t1.a[i])begin 
        foreach(t1.a[j])begin 
          $write("%0d ",t1.a[i][j]);
            end 
            $display();
       end
            $display("----------------------");
          end 
          
          end 
endmodule


//range between -2.35 to 4.35

class trans ; 
rand int a;
 real b; 
  
  constraint c1 { a inside {[-235:435]};}

  function void post_randomize();
    b=a/100.0;
    $display("the random vlaue is %0.2f",b);
    endfunction
  endclass 
  trans t1;
  module test; 
    int suc; 
    initial begin 
      t1=new;
      repeat(10)begin
       suc = t1.randomize();
      end 
    end 
    endmodule



// generating the unique numbers 
     
class trans;
     rand bit [3:0]  a;
     int b[$];
       
       constraint c2{foreach(b[i])
         a!=b[i];
                      }
        function void post_randomize();
          b.push_front(a);
          if(b.size()==6)
           b.delete();
           endfunction
      endclass
      
      trans t1; 
        module test; 
         int suc; 
         initial begin 
           t1= new; 
            repeat(10)begin 
            suc=t1.randomize();
             
              $display("%d",t1.a);
              
            end
         end  
         endmodule



//PYRAMIDS

class trans ; 
        rand bit [3:0] a[5][5];
       
         constraint c2{ foreach (a[i,j])
                        if(i==0&&j==0)
                           a[0][0]==10 ;
                        else if (j<=i) 
                        a[i][j]==10-j;
                        else 
                        a[i][j]==0;}
            
     endclass
     
 trans t1;
   module test;
      int suc; 
        initial begin 
          t1=new;
         
           suc = t1.randomize();
           foreach(t1.a[i])begin 
        foreach(t1.a[j])begin 
           if (t1.a[i][j]==0)
           $write(" ");
           else 
          $write("%0d ",t1.a[i][j]);
            end 
            $display();
       end
          end 
          
        
endmodule


class trans;
  rand logic [3:0] a[5][5];

  function void post_randomize();
    for (int i = 0; i < 5; i++) begin
      for (int j = 0; j < 5; j++) begin
        if (j <= i)
          a[i][j] = 10 - j;
        else
          a[i][j] =0;   
      end
    end
  endfunction
endclass

 trans t1;
   module test;
      int suc; 
        initial begin 
          t1=new;
         
           suc = t1.randomize();
           foreach(t1.a[i])begin 
        foreach(t1.a[j])begin 
          
          if (t1.a[i][j] ===0)
          $write("   ");
        else
          $write("%2d ", t1.a[i][j]);
      end
            $display();
       end
          
          
          end 
endmodule


class trans ; 
   rand int a;

   constraint c1{a inside {[2:999]};}

   endclass 

   function void post_randomize();
       int b; 
          b=0;
         for(int j = 2; j<a/2;j++)begin 
           if(a%j==0)
             b=1;
         end 
           if (b==1)
           $display("%0d",a);
  endfunction

  trans t1;
  module test; 
     int suc; 
      initial begin 
          t1=new; 
          repeat(10)begin 
           suc=t1.randomize();
          end 
      end 
      endmodule

 // Armstron number generation         
class trans ; 
   rand int a ; 
  rand int b ; 
  rand int c ; 
  rand int res; 
   
   constraint c1{a inside {[0:9]};
                 b inside {[0:9]};
                c inside {[0:9]};}
  constraint c2 {res == a*a*a + b*b*b + c*c*c;
                }
  constraint c3{ res == a*100+b*10+c*1;}

   endclass 

   trans t1  ; 
     module test ; 
       int suc; 
        initial begin 
           t1 =new;
          repeat(10)begin 
          suc=t1.randomize();
          $display(" the armstron number is %0d ",t1.res);
        end
        end
        endmodule

// prime generation 

class trans ; 
   rand int a;
    int b[$]={2,3,4,5,6,7,8,9};

   constraint c1{a inside {[2:999]};}
   constraint c2{foreach(b[i])
                    a%b[i]!=0;}

   endclass 
   trans t1  ; 
     module test ; 
       int suc; 
        initial begin 
           t1 =new;
          repeat(10)begin 
          suc=t1.randomize();
          $display(" the prime number is %0d ",t1.a);
        end
        end
        endmodule


// pascles triangle 

class trans ; 
   rand int a[3][3];

   constraint c1{ foreach(a[i,j])
                    
              a[i,j] inside { [ 1:20 ]};}
 
   endclass 
    function  void post_randomize();
       for (int i  =1; i<5;i++ ; ) begin
        for (int j  = 1 ;j<=i ;j++ ) begin
             a = (i-j+1)/j;
        end
       end
      
    endfunction

 trans t1;
   module test;
      int suc; 
        initial begin 
           suc = t1.randomize();
           foreach(t1.a[i])begin 
        foreach(t1.a[j])begin 
          $write("%0d ",t1.a[i][j]);
            end 
            $display();
       end 
          end 
endmodule

/*
Example : 1
//----------------------------------------------------------------------------------------------------------------------------------------------
Create a SystemVerilog class that randomizes an 8-bit variable data with the following rules:
data must be even
data must be in the range 20 to 100 (inclusive)
The upper nibble must be greater than the lower nibble
data must never repeat the previous value
Write the class, constraints, and a small test snippet that randomizes it 10 times.
*/ 


class trans ; 
   rand bit [7:0] a ;
   int pre_num;
   constraint c1 { data inside {[20:100]};
                    data % 2 == 0;
                    data[7:4]>data[0:3];
                   data!=pre_num; }
  
  function void pre_randomize();
     pre_num = data; 
  endfunction 

  endclass 

  trans t1;
  
  module test; 
    int suc; 
     
     initial begin 
       repeat (10)begin 
         suc=t1.randomize();
         $display("the randmized number is %d"t1.data);
       end 
     end 
     endmodule 


     // Example 2 : 5 members playng dice game, each of them throwing dice for 5 times, dice values can be 1-6. Print score of all members. 


 class trans ; 
   int playdice[5][5];
   int value [$];
   
   constraint c1 { foreach (playdice[i][j])
                    foreach (playdice[j]) playdice[j] inside {[1:6]};
                    foreach (playdice[j])
                     value.push_back (playdice.sum() with (int '(playdice[item.index][j])));}

    function void post_randomize ();
       $display("the value of the all the player are %p",vlaue);
        endfunction 

        endclass 

        trans t1;

        module test ; 
         int suc; 

          initial begin 
            foreach(t1.playdice([i,j]))
             suc =  t1.randomize ();
          end 
        endmodule 


  module test; 
        class trans ; 
          rand int dice; 
           int a [5][5];
           constraint c1 {dice inside {[1:6]};}
          
         endclass 
       trans = t1;
       fucntion void display ();
         int sum ; 
         int info[$];
         for (int i  = 0;i<5 ;i++ ) begin
            for (int j  =0 ;j<5 ;j++ ) begin
                  assert (t1.randomize);
                  sum = sum + t1.dice; 
                   $display("the player score is %p",t1.dice);
                  info.push_back(sum);
          
            end

         end
          display();
         $display("the player score is %p",info);
         endmodule
        
// triangle with constraing 


    class trans ; 

      rand int a [4][4];

      constraint c1 { foreach(a[i,j])
                           if (j<=i)
                          a[i][j]==j;
                           else a[i][j]==0;}
   
    endclass 

    trans t1; 

    module test ; 

     int suc ; 

      initial begin 
        t1=new; 

        suc = t1.randomize();

       
        foreach(t1.a[i])begin 
          foreach(t1.a[j])begin 
             if(t1.a[i][j]==0)begin 
           $write(" ");
        end 
        else 
            $write("%0d",t1.a[i][j]);
          end 
              $display();
        end 
      end 
      endmodule 

 // Code your testbench here
// or browse Examples

 // diagnal elements with 7 multification and other with 5 
 
class trans ; 
      rand int n;
      rand int a [][];
     constraint c1 {
    n inside {[3:7]};
    a.size() == n;
    foreach(a[i])
      a[i].size() == n;
  }
  constraint c3{ foreach(a[i,j])
    a[i][j]inside {[10:99]};}             
                    
      constraint c2{ foreach(a[i,j])
                           if (j==i)
                            (a[i][j] % 7 ==0);
                    else if(i+j==n-1)
                             (a[i][j] % 7 ==0);
                           else a[i][j]% 5 ==0;}
   
    endclass 

    trans t1; 

    module test ; 

     int success ; 

      initial begin 
        t1=new; 

        success = t1.randomize();

       
        foreach(t1.a[i])begin 
          foreach(t1.a[j])begin 
          
            $write(" %0d ",t1.a[i][j]);
          end 
              $display();
        end 
      end 
      endmodule 


      class trans ; 
   rand int a[20] ;
   
   constraint c1 { foreach (a[i])
                   a[i] dist{5:=3,10:=5,20:=4,15:=8 };
                     }
  

  endclass 

  trans t1;
  
  module test; 
    int suc; 
     
     initial begin 
       repeat (10)begin 
         suc=t1.randomize();
         $display("the randmized number is %d"t1.data);
       end 
     end 
     endmodule 


/* In the below transaction class definition, write your own logic in the space provided for you 
to meet the following requirements.              -- 10 Marks 
a. The dynamic array should contain 20 items. 
b. Out of 20 items, the values of 3 items should be equal to 5 at random positions. 
c. The values of 5 items must be 10 at random positions 
d. The values of 8 items must be 15 and the remaining 4 items must be 20. 
Note : Please don’t use distribution constraint, as it will not really meet this requirement & 
post randomize method
*/

           class trans ; 
   rand int a[20] ;
   
   constraint c1 { foreach (a[i])
                   a[i] dist{5:=3,10:=5,20:=4,15:=8 };
                     }
  

  endclass 

  trans t1;
  
  module test; 
    int suc; 
     
     initial begin 
       
         t1=new();
         suc=t1.randomize();
         $display("the randmized number is %p",t1.a);
       
     end 
     endmodule 




  // class test ; 

// rand bit[5:0]a[5];


// constraint c1{foreach(a[i])
//              if(i>0)
//              a[i-1]>a[i];}

// covergroup cg; 

// c1:coverpoint a[0] > a[1] {
//     bins low = {1};

// }

// endgroup 


// function new();
// cg = new();
// endfunction 
// endclass 


// test t; 


// module top;
// int suc; 

// initial begin 
//     t= new;
// suc = t.randomize();
//  t.cg.sample();
// if(!suc)begin 
//  $display("not randomized");
// end 

// $display("the array is %p",t.a);
// $display("the coverage is %0.2f",t.cg.get_coverage());
// end 

// endmodule 




// Write UVM SystemVerilog constraint for integer array of 10 elements where exactly 3 elements share the same value 
// (triplicate), and the remaining 7 elements are all unique and different from the triplicate value. Total: 8 distinct 
// values (1 appearing 3 times, 7 appearing once each).

// Requirements
// ▸
// ARRAY SIZE: Fixed at 10 elements.
// ▸
// TRIPLICATE: Exactly 3 elements must have identical value. Call this value dup_val.
// ▸
// UNIQUE REMAINDER: Remaining 7 elements must be pairwise unique (all different from each other) AND different from dup_val.
// ▸
// TOTAL DISTINCT VALUES: 8 unique values total. One value appears 3 times, seven values appear once.
// ▸
// INDEX FLEXIBILITY: The 3 identical elements can be at any indices (not fixed positions). Must randomize which indices contain the triplicate.
// ▸
// VALUE DOMAIN: Define element value range (e.g., [0:255]) large enough to provide 8+ distinct values.
// ▸
// NO CONSTRAINTS ON WHICH VALUE: Any value from domain can be the triplicate or unique values (randomized).



class test; 

rand int a[10];
rand int dup_val;

constraint c1{  dup_val inside {[0:255]};
               foreach(a[i])
               a[i] inside {[0:255]};}


constraint c2{foreach(a[i])
                   a.sum() with (int'(item==dup_val))==3;}

constraint c3{unique{a};}

endclass 


test t; 

module top; 
int suc; 

initial begin
t = new ; 
suc = t.randomize();

if(!suc)begin 
$display("not randomized");
end 
$display("the array is %p",t.a);
end 

endmodule 



// Generate dynamic array of exactly 300 elements. Elements take values from {0,1,2,3,4}. 
// UVM SV Constraints: (1) Each value (0,1,2,3,4) appears at least 40 times, 
// (2) Value 0 can appear consecutively, (3) Values 1,2,3,4 cannot appear consecutively (no adjacent repeats).
// Requirements


class test ; 

rand int a[300];

 constraint c2{ foreach(a[i])
            a[i] inside {[0:4]};}
constraint c1{a.sum with (int'(item == item inside {[1:4]}))>40;}

constraint c3{foreach(a[i])
                     if(i<299 && a[i]==0)
                      a[i]!=a[i+1];}
endclass 

test t; 


module top;
int suc; 

initial begin 
    t = new;
suc = t.randomize();

if(!suc)begin 
$display("not randomized ");
end 

$display("the array is %p",t.a);

end 
endmodule 




// Write UVM SV constraint for array where parity of index matches parity of value. Even indices (0,2,4,...) contain even values.
//  Odd indices (1,3,5,...) contain odd values. Support arbitrary integer values (positive, negative, or zero).


class test ; 
rand bit[5:0]a[10];

constraint c1{foreach(a[i])
                 if(i%2==0)
                a[i]%2==0;
                 else 
                a[i]%2==1;}


endclass 


test t; 


module top;
int suc; 

initial begin 
t = new;
suc = t.randomize();

if(!suc)begin 
$diplay("not randomized");

end 

$display("the array is %p",t.a);
end 

endmodule 




//  Generate two related dynamic arrays using UVM SystemVerilog constraints: (1) array1 size is in [6:9], (2) array2 size equals array1 size, 
// (3) array1 is sorted in ascending order, and (4) every array2 element is a member of array1.


class test ; 

rand int a1[];
rand int a2[];


constraint c1{a1.size() inside {[6:9]};
             a1.size == a2.size;}
constraint c6{foreach(a2[i])

               a2[i] inside {[3:99]};}

constraint c4{solve a2 before a1;}

constraint c2{foreach(a1[i])
              a1[i] inside {a2}; }

constraint c3{foreach(a1[i])
            if(i>0)
         a1[i-1]<a1[i];}
endclass 


test t; 

module top;
int suc; 

initial begin 
 t =new;
 suc = t.randomize();
if(!suc)begin 
$display("not randomized");
end 
$display("the array1 is %p",t.a1);
$display("the array2 is %p",t.a2);
end 

endmodule