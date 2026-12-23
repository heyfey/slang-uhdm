module dut #(parameter int P = 2) (output logic [7:0] o);
  typedef struct {logic [7:0] a; logic [7:0] b; logic [7:0] c;} us_t;
  us_t s;
  assign s = '{P, P + 1, 8'd3};
  assign o = s.b;
endmodule
