package pk; localparam int PW = 8; endpackage
module dut #(parameter int WIDTH = 8, parameter int N = 2) (input logic [WIDTH-1:0] d, output logic [WIDTH-1:0] o);
  
  if (1) begin : g
    function automatic logic [WIDTH-1:0] f(input logic [pk::PW-1:0] x);
      return x;
    endfunction
    assign o = f(d);
  end
endmodule
