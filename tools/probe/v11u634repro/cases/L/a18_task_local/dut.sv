module top(input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    function automatic logic pick(input logic [3:0] v);
      logic tv;
      tv = v[gi];
      return tv;
    endfunction
    always_comb begin : pr
      q[gi] = pick(din);
    end
  end
endmodule
