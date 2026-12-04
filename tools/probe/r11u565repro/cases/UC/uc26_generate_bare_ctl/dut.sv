// control of uc12: the bare call inside a generate block
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  if (1) begin : g
    assign z = f(a);
  end
endmodule
