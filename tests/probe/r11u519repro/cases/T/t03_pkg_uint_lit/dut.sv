package p;
  function automatic int unsigned w(input int unsigned n);
    if (n > 32'd1) begin
      return unsigned'($clog2(n));
    end else begin
      return 32'd1;
    end
  endfunction
endpackage
module dut(input logic [7:0] a, output logic [7:0] y);
  localparam int unsigned W = p::w(8);
  assign y = W + a;
endmodule
