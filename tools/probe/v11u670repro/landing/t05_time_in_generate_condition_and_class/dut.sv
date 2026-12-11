class C;
  time ct;
  function int w();
    return $bits(ct);
  endfunction
endclass
module top(output logic [7:0] o);
  time t;
  if ($bits(t) == 64) begin : g
    assign o = 8'd1;
  end else begin : h
    assign o = 8'd2;
  end
  logic [1:0] sel;
  logic [7:0] q;
  always_comb begin
    case (sel)
      2'd0: q = $bits(t);
      default: q = $bits(t) >> 1;
    endcase
  end
endmodule
