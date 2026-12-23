module dut #(parameter int WIDTH = 8) (input logic [WIDTH-1:0] d, output logic [1:0][WIDTH-1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    function automatic logic [WIDTH-1:0] f(input logic [WIDTH-1:0] x);
      return x;
    endfunction
    assign o[i] = f(d);
  end
endmodule
