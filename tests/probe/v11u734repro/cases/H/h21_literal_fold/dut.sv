module csr #(parameter int unsigned Width = 32, parameter bit [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
module top (output logic [4:0] o);
  typedef struct packed {logic a; logic [1:0] m; logic b; logic c;} s_t;
  localparam s_t R = 5'b00001;
  csr #(.Width($bits(s_t)), .RV({R})) u(.o);
endmodule
