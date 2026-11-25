module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  if (Seed > 1) begin : g
    assign y = f(Seed) ^ d;
  end else begin : h
    assign y = d;
  end
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
