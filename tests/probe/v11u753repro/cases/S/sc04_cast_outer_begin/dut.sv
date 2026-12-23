module top;
  int r;
  initial begin
    typedef logic [7:0] b_t;
    begin
      r = b_t'(300);
    end
  end
endmodule
