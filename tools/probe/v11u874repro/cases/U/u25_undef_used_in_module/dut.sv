class c extends bar;
  int x;
endclass
module top;
  c o;
  initial begin
    o = new;
    o.x = 1;
  end
endmodule
