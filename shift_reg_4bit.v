// shift_reg_4bit.v - 4-bit Parallel-In/Parallel-Out and Parallel-In/Serial-Out Shift Register

module shift_reg_4bit (
    input clk,          // Clock signal (positive edge triggered)
    input rst_n,        // Asynchronous Active-Low Reset
    input mode,         // Control signal: 1'b1 = Load/PIPO, 1'b0 = Shift/PISO
    input [3:0] par_in, // 4-bit Parallel Input Data
    output [3:0] par_out,// 4-bit Parallel Output Data (PIPO)
    output ser_out      // Serial Output (PISO - bit Q[0])
);

// Internal Register
reg [3:0] Q; 

// Assign outputs to the internal register
assign par_out = Q;
assign ser_out = Q[0]; // Serial output is the least significant bit

// Sequential Logic for the Shift Register
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Asynchronous reset clears the register
        Q <= 4'b0000; 
    end else begin
        // Synchronous operation
        if (mode) begin
            // Mode = 1'b1: Parallel Load (PIPO)
            Q <= par_in;
        end else begin
            // Mode = 1'b0: Shift Right (PISO)
            // The data is shifted to the right, Q[0] is shifted out
            Q <= {1'b0, Q[3:1]}; 
            // The most significant bit Q[3] is filled with '0' for a logical shift
            // If you wanted a Serial-In feature for the shift, you'd replace '1'b0' with a 'ser_in' port.
        end
    end
end

endmodule