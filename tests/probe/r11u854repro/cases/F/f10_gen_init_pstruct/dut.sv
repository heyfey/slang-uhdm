module top;
  int x;
  if (1) begin : g
    initial begin
      typedef struct packed {int a, b;} st_t;
      st_t ii;
      ii.b = x;
    end
  end
endmodule
