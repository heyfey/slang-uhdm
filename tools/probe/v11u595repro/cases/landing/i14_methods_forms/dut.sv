package p;
  interface class A;
    pure virtual function void f0();
    pure virtual function int f1(int a, input bit b = 1);
    pure virtual function string f2(ref int a, output logic [3:0] o);
    pure virtual task t0();
    pure virtual task t1(input int a, inout int b);
  endclass
endpackage
module top; p::A h; endmodule
