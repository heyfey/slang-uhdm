module dut #(parameter int PN = 2, parameter PU = 2, parameter logic [5:0] PL = 6'd1, parameter PS = 4'd1, parameter int signed PM = -2) (output logic [63:0] o);
  localparam int LN = 3;
  localparam logic [5:0] LL = 6'd1;
  typedef enum logic [2:0] {EA, EB, EC} en_t;
  function automatic int cf(input int a); return a; endfunction
  if (1) begin : blk
    logic [63:0] w;
    assign w = (1'b1 ? 4'd1 : 4'd2) << 3;
  end
endmodule
