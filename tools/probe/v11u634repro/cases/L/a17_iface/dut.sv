interface ifc(input logic [3:0] din);
  logic [3:0] q;
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      logic tv;
      tv = din[gi];
      q[gi] = tv;
    end
  end
endinterface
module top(input logic [3:0] din, output logic [3:0] q);
  ifc u(din);
  assign q = u.q;
endmodule
