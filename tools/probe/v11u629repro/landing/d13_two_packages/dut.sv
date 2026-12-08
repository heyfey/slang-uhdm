package pa; localparam int P = 255; endpackage
package pb; localparam int unsigned P = 255; endpackage
module dut (output logic [7:0] o, output logic [7:0] q);
  assign o = 8'(pa::P) - 8'd1;
  assign q = 8'(pb::P) - 8'd1;
endmodule
