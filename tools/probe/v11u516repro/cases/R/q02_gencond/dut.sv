module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    return '1;
  endfunction
  if (f(8'h1) == 8'hff) begin : g
    assign y = 8'h1;
  end else begin : h
    assign y = 8'h2;
  end
endmodule
