module leaf #(parameter int unsigned W = 4, parameter int unsigned Seed = 3) (input logic [W-1:0] d, output logic [W-1:0] o);
  assign o = d ^ W'(Seed);
endmodule
module mid #(parameter int unsigned K = 1) (input logic [3:0] d, output logic [3:0] o);
  leaf #(.W(4), .Seed(K)) m (.d(d), .o(o));
endmodule
module dut (input logic [3:0] d, output logic [3:0] o [6]);
  mid #(.K(5)) a0 (.d(d), .o(o[0]));
  for (genvar h = 0; h < 2; h++) begin : gh
    if (h == 1) begin : inner
      leaf #(.Seed(h + 1)) u (.d(d), .o(o[1]));
    end else begin : inner
      mid #(.K(h + 7)) u (.d(d), .o(o[2]));
    end
  end
  leaf ud (.d(d), .o(o[3]));
  if (1) begin : gi
    leaf #(.Seed(9)) u (.d(d), .o(o[4]));
    mid u2 (.d(d), .o(o[5]));
  end
endmodule
