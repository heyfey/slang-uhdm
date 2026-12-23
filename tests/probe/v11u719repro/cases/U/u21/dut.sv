typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
interface ifc;
  a1_t v;
endinterface
module top;
  ifc i();
endmodule
