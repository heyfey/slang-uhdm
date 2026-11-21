// r11u500 TB: `$bits` of a port typed by a type parameter in a continuous assignment.
module child #(parameter type req_t = logic) (input req_t r, output logic [7:0] y);
  assign y = $bits(r);
endmodule
module dut(input logic [5:0] r, output logic [7:0] y1, y2);
  child #(.req_t(logic [5:0])) u1 (.r(r), .y(y1));
  child u2 (.r(r[0]), .y(y2));
endmodule
