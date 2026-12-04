module top;
  covergroup cg with function sample(int a = 1, int b = 2);
    coverpoint a;
  endgroup
  cg c = new;
  initial c.sample(, 2);
endmodule
