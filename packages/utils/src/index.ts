import { ApiResponse,User } from '@monorepo/shared';

export function formatUserName(user: User): string {
  return `${user.name} (${user.email})`;
}

export function createSuccessResponse<T>(data: T): ApiResponse<T> {
  return {
    data,
    success: true,
  };
}

export function createErrorResponse(message: string): ApiResponse<null> {
  return {
    data: null,
    success: false,
    message,
  };
}
