import { Injectable, UnauthorizedException } from '@nestjs/common';
import { UsersService } from '../users/users.service';
import { LoginDto } from '../../common/dto/login.dto';

@Injectable()
export class AuthService {
  constructor(private _usersService: UsersService) {}

  async validateUser(email: string, password: string): Promise<any> {
    const user = await this._usersService.findByEmail(email);
    if (user && user.password === password) {
      const { password: _password, ...result } = user;
      return result;
    }
    return null;
  }

  async login(loginDto: LoginDto) {
    const user = await this.validateUser(loginDto.email, loginDto.password);
    if (!user) {
      throw new UnauthorizedException('Invalid credentials');
    }
    return {
      access_token: 'jwt_token_placeholder', // In a real app, generate JWT token
      user,
    };
  }
}
