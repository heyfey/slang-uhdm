module top #(parameter P = 8'h3C)(output logic [31:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [1:0][7:0] pa_t;
  localparam logic [7:0] LP = 8'h5A;
  logic [1:0][1:0][3:0] v = '{default: '{default: 4'h5}};
  assign o = 32'(v);
endmodule
