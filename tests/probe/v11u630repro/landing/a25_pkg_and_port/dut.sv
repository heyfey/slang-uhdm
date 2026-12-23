package pq; localparam logic [3:0] PG = 4'd9; endpackage
module dut #(parameter [3:0] H = 6) (output logic [7:0] w);
  assign w = {pq::PG, H};
endmodule
