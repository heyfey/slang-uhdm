typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
module top;
  a1_t v;
  initial begin
    v.r = 1.0;
    v.data = 8'h3;
  end
endmodule
