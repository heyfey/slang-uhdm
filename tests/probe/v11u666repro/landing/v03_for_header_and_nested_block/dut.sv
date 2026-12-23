module top(input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = 4'd0;
    for (var int i = 0; i < 2; i++) begin
      var [3:0] t;
      t = a;
      begin
        var q;
        q = t[0];
        o = o + q;
      end
    end
  end
endmodule
