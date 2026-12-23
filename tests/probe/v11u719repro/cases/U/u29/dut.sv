typedef enum logic [1:0] { A, B } e_t;
typedef struct { logic [1:0] e; bit [7:0] data; } us_t;
typedef us_t a1_t;
module top;
  a1_t v;
endmodule
