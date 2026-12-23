// program with typed constructors, parameters from the program
class B; int s = 2; endclass
class C #(int W = 1) extends B; function new(int v); s = v + W; endfunction endclass
program pg;
  localparam P = 3;
  B o;
  initial begin
    o = C#(P)::new(P);
    o = C::new(1);
  end
endprogram
module top();
  pg u();
endmodule
