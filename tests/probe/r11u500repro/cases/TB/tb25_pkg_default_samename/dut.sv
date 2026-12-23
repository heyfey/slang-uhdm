// r11u500 TB: a type parameter defaulting to a PACKAGE type of the SAME name (`req_t = pk::req_t`).
package pk;
  typedef struct packed { logic [5:0] a; logic b; } req_t;
endpackage
module dut #(parameter type req_t = pk::req_t, parameter int DW = $bits(req_t)) (output logic o);
  assign o = '0;
endmodule
