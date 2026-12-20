module top;
  int r;
  initial fork
    begin
      typedef logic [3:0] b_t;
      r = b_t'(20);
    end
  join
endmodule
