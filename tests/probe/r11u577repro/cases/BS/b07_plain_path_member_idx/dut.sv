typedef struct packed { logic v; logic [7:0] strb; } req_t;
// The index inside the member select of a path, right-hand side the path.
typedef struct packed { logic [3:0][7:0] d; } m_t;
module dut(input m_t a, input logic [1:0] k, output logic [7:0] w);
  assign w = a.d[k];
endmodule
