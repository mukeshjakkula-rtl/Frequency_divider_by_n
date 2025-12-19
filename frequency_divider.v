// design for f/N frequency divder 

module frequency_divider#(parameter N = 9)(
  input wire clk,rst,
  output reg clk_out
);
  wire[4:0]value,e,o;
  wire rstn;
  reg[4:0]count;
  reg clk_e, clk_o;
  
  // resets when ever count is equal to the given parameter N
  assign rstn = (rst | (count == N));
  assign value = N;
  assign e = (value/2);
  assign o = (value/2);
  
  // using asynchronus reset so that counter wont have the one extra state 
  always@(posedge clk, posedge rstn) begin
    if(rstn) begin
      clk_e <= 1'b0;
      clk_o <= 1'b0;
      count <= 4'b000;
    end else begin
      count <= count + 1;
      if(count ==  ((e - 1) && (value != 2))) begin // using -1 because to avoid one exta count to toggling.
          clk_e <= ~clk_e;							// we need to toggle as soon as we see 2 cant count 2 it becomes 3 
                                    				// count starts from 0 so for 4 we need to toggle at 0,1 -toggle- 2,3.
      end
      if(value == 2) begin
          clk_e <= ~clk_e;
      end
    end 
    end 
  
  // using negedge to get those toggling for odd number of N
  always@(negedge clk) begin
    if(count == o) begin
      clk_o <= ~clk_o;
    end 
  end 
  
  assign clk_out = value[0] ? clk_o : clk_e;
endmodule 
