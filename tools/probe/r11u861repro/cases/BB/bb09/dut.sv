module sub #(parameter int W = 8, parameter bit X = 0);
  logic [15:0] d;
  logic [15:0] q;
  if (W > 0) begin : gen_a
    always_comb begin
      q = '0;
      if (X) begin : gen_x
        q = {d[W-1:8], d[7:0]};
      end else begin : gen_nx
        q = d;
      end
    end
  end
endmodule
module top;
  sub #(.W(8)) u0();
  sub #(.W(16), .X(1)) u1();
endmodule
