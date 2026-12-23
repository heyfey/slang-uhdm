// § pasteJoinedWrittenEnd803
`define PAR(OP) (NO``OP)
module top(input logic [3:0] k, output logic [2:0][3:0] y);
  localparam logic [3:0] NOEEEEE = 4'h6;
  for (genvar g = 0; g < 3; g++) begin : gb
    assign y[g] = k & `PAR(EEEEE);
  end
endmodule
