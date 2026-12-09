module top(output logic [3:0] o);
  let A = 2;
  initial begin
    o = 4'd0;
    repeat (A) o = o + 4'd1;
  end
endmodule
