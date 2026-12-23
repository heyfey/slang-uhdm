typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    a1_t v;
  end
  if (1) begin : h
    a1_t w;
  end
endmodule
