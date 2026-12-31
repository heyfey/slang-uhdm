class c;
  extern function int f(int a);
endclass
module top;
  c o;
  int r;
  initial begin
    o = new;
    r = o.f(1);
  end
endmodule
