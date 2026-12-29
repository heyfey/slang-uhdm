module top;
  int x;
  initial
    for (int i = 0; i < 2; i++) begin
      typedef struct packed {int a, b;} st_t;
      st_t ii;
      ii.b = x + i;
    end
endmodule
