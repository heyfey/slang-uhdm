module top (output logic [3:0] lo_o);
parameter c = 4'h5;
typedef struct {
  bit [3:0] lo = c;
  bit [3:0] hi;
} t_t;
t_t p1;
  assign lo_o = p1.lo;
endmodule
