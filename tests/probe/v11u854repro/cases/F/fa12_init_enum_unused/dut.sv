module top;
  int x;
  initial begin
    typedef enum logic [1:0] {RED, GREEN = 2} st_t;
    x = 1;
  end
endmodule
