module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [7:0] r = '1;
    r = r & m;
    return r;
  endfunction
  if (f(8'h5) == 8'h5) begin : g
    assign y = 8'h1;
  end else begin : h
    assign y = 8'h2;
  end
endmodule
