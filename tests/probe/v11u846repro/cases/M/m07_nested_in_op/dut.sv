module top (input logic [7:0] b, output logic [7:0] y);
  let inc(p) = p + 8'd1;
  let mix(q) = inc(q) & 8'hf0;
  assign y = mix(b);
endmodule
