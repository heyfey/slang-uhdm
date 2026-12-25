(* k = "v" *)
package pk;
  parameter P = 1;
endpackage
module top(output logic y);
  assign y = pk::P;
endmodule
