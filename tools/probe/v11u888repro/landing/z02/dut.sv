// landing 888 z02: variables and nets of typedef types with an initializer, with and without a keyword
module dut (input [7:0] a, output [7:0] o);
  typedef enum logic [1:0] {IDLE, RUN, DONE} st_t;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  typedef union packed { logic [7:0] raw; pair_t p; } un_t;
  typedef logic [7:0] vec_t;
  typedef time tm_t;
  st_t   s0 = RUN;
  pair_t p0 = 8'h12;
  un_t   u0 = 8'h34;
  vec_t  v0 = 8'h56;
  tm_t   t0 = 3;
  var  pair_t p1 = 8'h78;
  wire pair_t p2 = a;
  wire vec_t  v1 = a;
  var  vec_t  v2 = 8'h9a;
  pair_t p3;
  assign o = p2 ^ v1 ^ v0;
endmodule
